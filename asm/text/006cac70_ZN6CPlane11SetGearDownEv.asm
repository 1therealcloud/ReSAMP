.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
extern unk_871900:byte
public _ZN6CPlane11SetGearDownEv
.text segment byte public use32 'CODE'
_ZN6CPlane11SetGearDownEv:
mov edx, dword ptr [ecx + 0384h]
xor eax, eax
mov dword ptr [ecx + 09CCh], eax
fld dword ptr [edx + 010h]
fdiv dword ptr ds:[unk_871900]
mov byte ptr [ecx + 05A5h], al
mov byte ptr [ecx + 05A6h], al
mov byte ptr [ecx + 05A7h], al
mov byte ptr [ecx + 05A8h], al
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx + 098h]
ret
db 090h,090h,090h,090h
.text ends
end
