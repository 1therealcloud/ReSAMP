.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZTV25CTaskComplexPolicePursuit:byte
public _ZN25CTaskComplexPolicePursuitC2Ev
.text segment byte public use32 'CODE'
_ZN25CTaskComplexPolicePursuitC2Ev:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov al, byte ptr [esi + 0Ch]
and al, 0FCh
or al, 4
mov byte ptr [esi + 0Ch], al
xor eax, eax
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov dword ptr [esi], offset _ZTV25CTaskComplexPolicePursuit
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
