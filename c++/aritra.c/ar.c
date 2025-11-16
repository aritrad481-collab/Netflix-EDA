
#include <stdio.h>
#include <stdbool.h>

#define N 8

int board[N][N];
int solutionCount = 0;

void printBoard() {
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            if (board[i][j]) {
                printf("(%d, %d) ", i + 1, j + 1);
            }
        }
    }
    printf("\n");
}

bool isSafe(int row, int col) {
    int i, j;

    for (i = 0; i < col; i++) {
        if (board[row][i]) return false;
    }

    for (i = row, j = col; i >= 0 && j >= 0; i--, j--) {
        if (board[i][j]) return false;
    }

    for (i = row, j = col; j >= 0 && i < N; i++, j--) {
        if (board[i][j]) return false;
    }

    return true;
}

void solveNQUtil(int col) {
    if (col >= N) {
        solutionCount++;
        printf("Solution #%d: ", solutionCount);
        printBoard();
        return;
    }

    for (int i = 0; i < N; i++) {
        if (isSafe(i, col)) {
            board[i][col] = 1;
            solveNQUtil(col + 1);
            board[i][col] = 0;
        }
    }
}

int main() {
    for (int i = 0; i < N; i++)
        for (int j = 0; j < N; j++)
            board[i][j] = 0;

    solveNQUtil(0);

    printf("Total solutions for %d queens: %d\n", N, solutionCount);

    return 0;
}