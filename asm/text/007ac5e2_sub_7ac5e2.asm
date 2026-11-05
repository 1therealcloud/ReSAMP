.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b4e06:near
extern sub_7b4e7f:near
extern sub_7b6118:near
extern sub_7b686e:near
extern sub_7b68ac:near
extern sub_7b6903:near
extern sub_7b6ef6:near
extern sub_7b7088:near
extern sub_7b713a:near
extern sub_7b71bf:near
extern sub_7b7264:near
extern sub_7b7317:near
extern sub_7b73b1:near
extern sub_7b7437:near
extern sub_7b7494:near
extern sub_7b74dd:near
extern sub_7b752f:near
extern sub_7b83ee:near
extern sub_7b85f4:near
extern sub_7b8782:near
extern sub_7b88e8:near
extern sub_7b89f8:near
extern sub_7b8c36:near
extern sub_7b8e06:near
extern sub_7b9128:near
extern sub_7b91fa:near
extern sub_7b92c6:near
extern sub_7b93fa:near
extern sub_7b96f6:near
extern sub_7b98ae:near
extern sub_7b99b9:near
extern sub_7b9ab9:near
extern sub_7b9bc5:near
extern sub_7b9c9a:near
extern sub_7b9d6e:near
extern sub_7b9e71:near
extern sub_7b9f61:near
extern sub_7ba139:near
extern sub_7ba36d:near
extern sub_7ba5b2:near
extern sub_7ba7e6:near
public sub_7ac5e2
.text segment byte public use32 'CODE'
sub_7ac5e2:
mov eax, dword ptr [esp + 4]
mov ecx, offset sub_7b91fa
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 088h], ecx
mov ecx, offset sub_7b89f8
mov dword ptr [eax], offset sub_7b686e
mov dword ptr [eax + 4], offset sub_7b9c9a
mov dword ptr [eax + 0Ch], offset sub_7b92c6
mov dword ptr [eax + 010h], offset sub_7ba139
mov dword ptr [eax + 014h], offset sub_7b6903
mov dword ptr [eax + 018h], offset sub_7b9bc5
mov dword ptr [eax + 024h], offset sub_7b68ac
mov dword ptr [eax + 028h], offset sub_7b9d6e
mov dword ptr [eax + 01Ch], offset sub_7b9e71
mov dword ptr [eax + 020h], offset sub_7b6ef6
mov dword ptr [eax + 054h], offset sub_7b9f61
mov dword ptr [eax + 040h], offset sub_7b96f6
mov dword ptr [eax + 050h], offset sub_7b4e7f
mov dword ptr [eax + 04Ch], offset sub_7b4e06
mov dword ptr [eax + 060h], offset sub_7ba7e6
mov dword ptr [eax + 064h], offset sub_7ba5b2
mov dword ptr [eax + 058h], offset sub_7b752f
mov dword ptr [eax + 048h], offset sub_7b93fa
mov dword ptr [eax + 0C4h], offset sub_7b7264
mov dword ptr [eax + 0C8h], offset sub_7b7088
mov dword ptr [eax + 0CCh], offset sub_7b7437
mov dword ptr [eax + 0D0h], offset sub_7b7317
mov dword ptr [eax + 0D4h], offset sub_7b71bf
mov dword ptr [eax + 0D8h], offset sub_7b7494
mov dword ptr [eax + 044h], offset sub_7b73b1
mov dword ptr [eax + 0BCh], offset sub_7b713a
mov dword ptr [eax + 0C0h], offset sub_7b74dd
mov dword ptr [eax + 02Ch], offset sub_7b98ae
mov dword ptr [eax + 06Ch], offset sub_7ba36d
mov dword ptr [eax + 034h], offset sub_7b99b9
mov dword ptr [eax + 070h], offset sub_7b9ab9
mov dword ptr [eax + 0E8h], offset sub_7b9128
mov dword ptr [eax + 0114h], offset sub_7b6118
mov dword ptr [eax + 0ECh], offset sub_7b85f4
mov dword ptr [eax + 0F0h], offset sub_7b8782
mov dword ptr [eax + 0F4h], offset sub_7b88e8
mov dword ptr [eax + 0F8h], offset sub_7b83ee
mov dword ptr [eax + 0FCh], offset sub_7b8e06
mov dword ptr [eax + 0100h], offset sub_7b8c36
mov dword ptr [eax + 0104h], ecx
mov dword ptr [eax + 0110h], ecx
ret
.text ends
end
