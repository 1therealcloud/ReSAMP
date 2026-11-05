.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTaskComplexSitDownThenIdleThenStandUp:byte
public CTaskComplexSitDownThenIdleThenStandUp__ctor
.text segment byte public use32 'CODE'
CTaskComplexSitDownThenIdleThenStandUp__ctor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov cl, byte ptr [esp + 0Ch]
mov dl, byte ptr [esp + 010h]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi], offset __vt__CTaskComplexSitDownThenIdleThenStandUp
mov byte ptr [esi + 010h], cl
mov byte ptr [esi + 011h], dl
mov byte ptr [esi + 012h], 0
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h
.text ends
end
