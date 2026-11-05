.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
extern unk_871900:byte
public _ZN6CPlane9SetGearUpEv
.text segment byte public use32 'CODE'
_ZN6CPlane9SetGearUpEv:
mov eax, dword ptr [ecx + 0384h]
mov dword ptr [ecx + 09CCh], 03F800000h
fld dword ptr [eax + 010h]
fdiv dword ptr ds:[unk_871900]
mov edx, dword ptr [ecx + 0388h]
mov al, 2
fmul dword ptr ds:[unk_858b8c]
fmul dword ptr [edx + 030h]
mov byte ptr [ecx + 05A5h], al
mov byte ptr [ecx + 05A6h], al
fstp dword ptr [ecx + 098h]
mov byte ptr [ecx + 05A7h], al
mov byte ptr [ecx + 05A8h], al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
