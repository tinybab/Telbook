fnames = ["佐藤", "鈴木", "高橋"]
gnames = ["太郎","次郎","花子"]

0.upto(2) do |idx|
    Telephone.create(
        friend_id: idx+1,
        name: "#{fnames[idx]} #{gnames[idx]}",
        number: "03-1234-567#{(idx+8)%10}",
        mobile: (idx==0)
    )
end