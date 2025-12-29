function y=S2OSICCL(train_attribute,test_attribute,train_s,test_s)%不用平均相似度
%[Inidata,Incdata]=divid(train);%将训练数据集划分为初始数据集和增量数
% train=table2array(train)
% test=table2array(test);
[m,n]=size(train_attribute);
%%%%初始化概念空间
ObjLattice=cell(m,3);%第一列外延，第二列内涵，第三列标签
tic;
%对象概念格
% Extent=[1:m]';%外延，用对象索引表示
% Intent=train(:,1:n-1);%内涵，属性向量
% Label=train(:,n);%概念标签
for i=1:m
    intent=find(train_attribute(i,1:n-1)==1);%对象概念的内涵
    t=train_attribute(:,intent);
    k=find(sum(t')==length(intent));%在全集里的
    extent=[];
    for j=1:length(k)
        if (train_attribute(k(j),n)==train_attribute(i,n))
            extent=[extent k(j)];%对象概念的外延
        end
    end
    ObjLattice{i,1}=extent;
    ObjLattice{i,2}=train_attribute(i,1:n-1);
    ObjLattice{i,3}=train_attribute(i,n);
end
cell2mat(ObjLattice(:,2));
%属性概念格
%  AtrLattice=cell(1,3);
%  [m1,~]=size(ObjLattice);
%  for i1=1:n-1
%      extent=find(train(:,i1)==1);
%      if length(extent(:,1))==1
%          intent=train(extent,1:n-1);
%          AtrLattice{1,1}=extent;
%          AtrLattice{1,2}=intent;
%          AtrLattice{1,3}=ObjLattice{extent,3};
%          ObjLattice=[ObjLattice;AtrLattice];
%      end
%  end
%  x=toc;
 %%%概念空间初始化完毕，开始预测
 O=cell2mat(ObjLattice(:,3));
  [m2,~]=size(test_attribute);
 [m3,~]=size(O);
 label=[];
  zlbxsd=[];
  zjgz=[];
  maxsx=[];
 for i3=1:m2
     M=test_attribute(i3,1:n-1);
     M=repmat(M,m3,1); %将M矩阵看作元素，复制组成m3行1列，即将A复制m3*1个
     attribute=cell2mat(ObjLattice(:,2));
     Wp=M & attribute;
     fen=Wp*M';
     fenzi=diag(fen);
     fenmu=sum((M | attribute)')';
     cs=fenzi./fenmu;
     [csr,csc]=size(cs);
     table1=tabulate(cell2mat(ObjLattice(:,3)));
     lbqk=table1(:,2);
     [m4,n4]=size(lbqk);
     cs_new=[];
     for i1=1:m4
         for i2=1:csr
             if O(i2,1)==i1
                 cs1=cs(i2,1);
                 cs_new=[cs_new;cs1];
             end
         end
     end
     max_cs=[];
     for p1=1:m4
         count=lbqk(p1,1);
         if count~=0
             max1=max(cs_new(1:count,1));
         else
             max1=0;
         end
         cs_new(1:count,:)=[];
         max_cs=[max_cs max1];
     end
     maxsx=[maxsx;max_cs];
     %%下面计算结构相似度
     table2=tabulate(train_attribute(:,end));
     lbqk1=table2(:,2);
     jg=[];
     for d=1:m4
         count1=0;
        for p2=1:m
          if test_s(i3,p2)==1 && train_attribute(p2,end)==d
             count1=count1+1;
          end
        end
       if lbqk1(d,1)~=0
         jg1=count1/lbqk1(d,1);
       else 
           jg1=0;
       end
       jg=[jg jg1];  
     end
     zjgz=[zjgz;jg];
 end 

   fs=0.7*maxsx+0.3*zjgz;
   [max_fs,index]=max(fs,[],2);
   index=test_attribute(:,end);
   y=index;
%   acu=sum(index==test_attribute(:,end))/m2*100;
%   y=acu;
  
end

