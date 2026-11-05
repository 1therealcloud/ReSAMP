.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleSay@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
public ??0CTaskSimpleSay@@QAE@IH@Z
.text segment byte public use32 'CODE'
??0CTaskSimpleSay@@QAE@IH@Z:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 8], eax
xor eax, eax
mov dword ptr [esi], offset ??_7CTaskSimpleSay@@6B@
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 018h], al
mov byte ptr [esi + 019h], al
mov eax, esi
pop esi
ret 8
.text ends
end
