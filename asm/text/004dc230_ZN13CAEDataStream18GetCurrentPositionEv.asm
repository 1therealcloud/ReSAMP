.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetFilePointer@16:byte
public _ZN13CAEDataStream18GetCurrentPositionEv
.text segment byte public use32 'CODE'
_ZN13CAEDataStream18GetCurrentPositionEv:
push esi
push 1
push 0
mov esi, ecx
mov eax, dword ptr [esi + 4]
push 0
push eax
call dword ptr ds:[__imp__SetFilePointer@16]
sub eax, dword ptr [esi + 014h]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
