.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTaskSimpleTired:byte
public CTaskSimpleTired__ctor
.text segment byte public use32 'CODE'
CTaskSimpleTired__ctor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 8], eax
xor eax, eax
mov dword ptr [esi], offset __vt__CTaskSimpleTired
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 010h], eax
mov byte ptr [esi + 014h], al
mov byte ptr [esi + 015h], al
mov dword ptr [esi + 018h], eax
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
