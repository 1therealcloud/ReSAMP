.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7acab8:near
extern sub_7acb21:near
extern sub_7acb56:near
extern sub_7acbe1:near
extern sub_7acc40:near
extern sub_7acd1e:near
extern sub_7acde8:near
extern sub_7acecb:near
public sub_7acf59
.text segment byte public use32 'CODE'
sub_7acf59:
mov eax, dword ptr [esp + 4]
mov ecx, offset sub_7acc40
mov dword ptr [eax], offset sub_7acab8
mov dword ptr [eax + 4], offset sub_7acb56
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], offset sub_7acde8
mov dword ptr [eax + 010h], offset sub_7acecb
mov dword ptr [eax + 014h], offset sub_7acb21
mov dword ptr [eax + 018h], offset sub_7acbe1
mov dword ptr [eax + 01Ch], offset sub_7acd1e
mov dword ptr [eax + 088h], ecx
ret 4
.text ends
end
