function [train,test]=divid(data,testRatio)%将数据随机的分成训练集和测试集
% 训练集索引
trainIndices = crossvalind('HoldOut', size(data, 1), testRatio);
% 测试集索引
testIndices = ~trainIndices;
% 训练集和训练标签
trainData = data(trainIndices, :);
% 测试集和测试标签
testData = data(testIndices, :);
train=trainData;
test=testData;
end
