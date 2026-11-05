.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexJump@@6B@:byte
extern _ZN12CTaskComplexC2Ev:near
public ??0CTaskComplexJump@@QAE@I@Z
.text segment byte public use32 'CODE'
??0CTaskComplexJump@@QAE@I@Z:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi], offset ??_7CTaskComplexJump@@6B@
mov byte ptr [esi + 010h], 0
mov eax, esi
pop esi
ret 4
db 090h
.text ends
end
