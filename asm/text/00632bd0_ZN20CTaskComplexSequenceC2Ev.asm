.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZTV20CTaskComplexSequence:byte
public _ZN20CTaskComplexSequenceC2Ev
.text segment byte public use32 'CODE'
_ZN20CTaskComplexSequenceC2Ev:
push esi
push edi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
xor eax, eax
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 034h], eax
mov byte ptr [esi + 038h], al
mov dword ptr [esi + 03Ch], eax
lea edi, [esi + 010h]
mov dword ptr [esi], offset _ZTV20CTaskComplexSequence
mov ecx, 8
rep stosd
pop edi
mov eax, esi
pop esi
ret
db 090h
.text ends
end
