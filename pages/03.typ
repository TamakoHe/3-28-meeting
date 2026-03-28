#set heading(numbering: "1.")
#set text(size: 15pt, font: ("Times New Roman","Source Han Serif SC"))
= 目前我发现存在的问题
+ vae的问题
  vae本身就有一定的衰减，我也用图片做了验证，也就是说至少这方面我们得用训练集来微调，得到我们自己的权重
+ drifting的问题
  我们对比一下官方的实验配置:\
  - 数据集:ImageNet($256 times 256$) 类别标签数$N_c=128$
  - 每个类别的正样本$N_"pos"=128$
  - $N_"neg"=64$
  - 有效batch size:$B=N_c times N_"reg"=8192$ *8192!* 这是个巨大的数字了 也就是需要大量的正负样本参与计算 我加了负样本序列 
  - drifting模型所需的epoch特别多