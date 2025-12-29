jdw=[];
for i=1:5
    [train,test]=divid(data,0.2);
    [train1,test1]=divid(train,0.9);%此处进行调参
    train1_attribute=train1(:,852:end);
    test1_attribute=test1(:,852:end);
    train1_s=train1(:,1:851);
    test1_s=test1(:,1:851);
    yc=S2OSICCL(train1_attribute,test1_attribute,train1_s,test1_s);
    train=[train1;test1(:,1:2075) yc];
    train_attribute=train(:,852:end);
    test_attribute=test(:,852:end);
    test_s=test(:,1:851);
    y=S2OSICCLjd(train_attribute,test_attribute,test_s);
    jdw=[jdw y];
end
jdw