.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTask_86DE30:byte
public CTask_86DE30__constructor
.text segment byte public use32 'CODE'
CTask_86DE30__constructor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov cl, byte ptr [esi + 020h]
xor eax, eax
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 01Ch], eax
and cl, 0FCh
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 0Ch], 08Ch
mov dword ptr [esi + 018h], 040800000h
mov byte ptr [esi + 020h], cl
mov dword ptr [esi], offset __vt__CTask_86DE30
mov byte ptr [esi + 028h], 1
mov eax, esi
pop esi
ret
db 090h,090h
.text ends
end
