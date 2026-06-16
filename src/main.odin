package main

import "core:c"

import rl "vendor:raylib"


Paddle :: struct {
    rect : rl.Rectangle,
    vel : rl.Vector2
}

main :: proc() {
    screenWidth := 800
    screenHeight := 450
    blockRows := 10
    blockCols := 5
    screenHeightHalved := screenHeight / 2
    blockHeight := screenHeightHalved / blockRows
    blockWidth := screenWidth / blockCols
    blockArea := rl.Vector2 {f32(blockWidth),f32(blockHeight)}
    paddleSpeed := 200
    paddleDecel := 5
    startingPaddleLength := blockWidth
    paddleHeight := blockHeight / 2
    paddle := Paddle {
        rect = rl.Rectangle {
            x = f32((screenWidth / 2) - (startingPaddleLength / 2)),
            y = f32(screenHeight - paddleHeight),
            width = f32(startingPaddleLength),
            height = f32(paddleHeight),
        }

    }

    rl.InitWindow(c.int(screenWidth),c.int(screenHeight),"Breakout Fuckaround")
    rl.SetTargetFPS(60)





    for !rl.WindowShouldClose() {
        //update the paddle position
        paddle.vel.x *= .99
        if rl.IsKeyPressed(.D) {
            paddle.vel.x = f32(paddleSpeed)
        }
        if rl.IsKeyPressed(.A) {
            paddle.vel.x = f32(paddleSpeed * -1)
        }


        paddle.rect.x += paddle.vel.x * rl.GetFrameTime()

        //bounds checking
        if paddle.rect.x < 0 {
            paddle.rect.x = 0
        }
        if paddle.rect.x + paddle.rect.width > f32(screenWidth) {
            paddle.rect.x = f32(screenWidth) - paddle.rect.width
        }

        //Drawing
        rl.BeginDrawing()
        rl.ClearBackground(rl.BLACK)
        for y in 0..=blockRows {
            for x in 0..=blockCols{
                blockPos := rl.Vector2 {f32(x * blockWidth), f32(y * blockHeight)}
                block := rl.Rectangle{
                    x = blockPos.x,
                    y = blockPos.y,
                    width = blockArea.x,
                    height = blockArea.y,

                }
                rl.DrawRectangleRec(block, rl.RED)
                rl.DrawRectangleLinesEx(block, 4, rl.BLACK)
                rl.DrawRectangleRec(paddle.rect, rl.WHITE)


            }
        }
        rl.EndDrawing()
    }
}


