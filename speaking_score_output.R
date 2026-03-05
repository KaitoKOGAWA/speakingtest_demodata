# 1. 必要なパッケージのインストールと読み込み
if (!require("fmsb")) install.packages("fmsb")
library(fmsb)

# 2. データの読み込み（ダイアログでファイルを選択）
# file.choose() を使うことで、実行時にエクスプローラーが開きます
file_path <- file.choose()
data <- read.csv(file_path, fileEncoding = "UTF-8", check.names = FALSE)

# 出力ファイル名を元のファイル名に基づいて自動生成（例：scores.pdf）
output_name <- gsub("\\.csv$", ".pdf", basename(file_path))

# 3. PDF出力の開始設定
pdf(output_name, width = 7, height = 7, family = "Japan1GothicBBB")

# 4. 全員分のグラフを自動生成するループ処理
for (i in 1:nrow(data)) {
  
  # i番目の生徒の名前とスコアを取得
  student_name <- data[i, 1] 
  student_scores <- data[i, 2:ncol(data)]
  
  # fmsbパッケージ用のデータ整形
  # 1行目に最大値、2行目に最小値を結合
  max_val <- rep(5, ncol(student_scores)) 
  min_val <- rep(0, ncol(student_scores)) 
  radar_data <- rbind(max_val, min_val, student_scores)
  
  # レーダーチャートの描画
  radarchart(
    radar_data,
    axistype = 1,
    # 軸（目盛り）の設定
    axislabcol = "grey",
    caxislabels = seq(0, 5, 1), # 0から5までの目盛り
    # デザインの設定
    pcol = rgb(0.2, 0.5, 0.5, 0.9), 
    pfcol = rgb(0.2, 0.5, 0.5, 0.5),
    plwd = 2,                       
    cglcol = "grey",                
    cglty = 1,                      
    vlcex = 1.2,                    
    title = paste(student_name, "さんのスピーキング評価")
  )
}

# 5. PDF出力の終了
dev.off()

# 完了メッセージ
cat("処理が完了しました！\n出力ファイル:", output_name, "\n")