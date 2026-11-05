.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b4e06:near
extern sub_7b4e7f:near
extern sub_7b4f19:near
extern sub_7b4f97:near
extern sub_7b5059:near
extern sub_7b5409:near
extern sub_7b560f:near
extern sub_7b579d:near
extern sub_7b5903:near
extern sub_7b5a13:near
extern sub_7b5c51:near
extern sub_7b5e21:near
extern sub_7b6118:near
extern sub_7b679a:near
extern sub_7b686e:near
extern sub_7b68ac:near
extern sub_7b6903:near
extern sub_7b693a:near
extern sub_7b6a06:near
extern sub_7b6b3a:near
extern sub_7b6e36:near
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
extern sub_7b7656:near
extern sub_7b7761:near
extern sub_7b7861:near
extern sub_7b7a7f:near
extern sub_7b7b54:near
extern sub_7b7c28:near
extern sub_7b7d2b:near
extern sub_7b7e1b:near
extern sub_7b7ff3:near
extern sub_7b8227:near
public sub_7ac441
.text segment byte public use32 'CODE'
sub_7ac441:
mov eax, dword ptr [esp + 4]
mov ecx, offset sub_7b693a
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 088h], ecx
mov ecx, offset sub_7b5a13
mov dword ptr [eax], offset sub_7b686e
mov dword ptr [eax + 4], offset sub_7b7b54
mov dword ptr [eax + 0Ch], offset sub_7b6a06
mov dword ptr [eax + 010h], offset sub_7b7ff3
mov dword ptr [eax + 014h], offset sub_7b6903
mov dword ptr [eax + 018h], offset sub_7b7a7f
mov dword ptr [eax + 024h], offset sub_7b68ac
mov dword ptr [eax + 028h], offset sub_7b7c28
mov dword ptr [eax + 01Ch], offset sub_7b7d2b
mov dword ptr [eax + 020h], offset sub_7b6ef6
mov dword ptr [eax + 054h], offset sub_7b7e1b
mov dword ptr [eax + 040h], offset sub_7b6e36
mov dword ptr [eax + 050h], offset sub_7b4e7f
mov dword ptr [eax + 04Ch], offset sub_7b4e06
mov dword ptr [eax + 060h], offset sub_7b5059
mov dword ptr [eax + 064h], offset sub_7b4f97
mov dword ptr [eax + 058h], offset sub_7b752f
mov dword ptr [eax + 048h], offset sub_7b6b3a
mov dword ptr [eax + 0C4h], offset sub_7b7264
mov dword ptr [eax + 0C8h], offset sub_7b7088
mov dword ptr [eax + 0CCh], offset sub_7b7437
mov dword ptr [eax + 0D0h], offset sub_7b7317
mov dword ptr [eax + 0D4h], offset sub_7b71bf
mov dword ptr [eax + 0D8h], offset sub_7b7494
mov dword ptr [eax + 044h], offset sub_7b73b1
mov dword ptr [eax + 0BCh], offset sub_7b713a
mov dword ptr [eax + 0C0h], offset sub_7b74dd
mov dword ptr [eax + 02Ch], offset sub_7b7656
mov dword ptr [eax + 06Ch], offset sub_7b8227
mov dword ptr [eax + 034h], offset sub_7b7761
mov dword ptr [eax + 070h], offset sub_7b7861
mov dword ptr [eax + 0E8h], offset sub_7b679a
mov dword ptr [eax + 0114h], offset sub_7b6118
mov dword ptr [eax + 0ECh], offset sub_7b560f
mov dword ptr [eax + 0F0h], offset sub_7b579d
mov dword ptr [eax + 0F4h], offset sub_7b5903
mov dword ptr [eax + 0F8h], offset sub_7b5409
mov dword ptr [eax + 0FCh], offset sub_7b5e21
mov dword ptr [eax + 0100h], offset sub_7b5c51
mov dword ptr [eax + 0104h], ecx
mov dword ptr [eax + 0110h], ecx
mov dword ptr [eax + 0B0h], offset sub_7b4f19
ret
.text ends
end
