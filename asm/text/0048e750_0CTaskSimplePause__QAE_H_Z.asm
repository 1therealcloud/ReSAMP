.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimplePause@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
public ??0CTaskSimplePause@@QAE@H@Z
.text segment byte public use32 'CODE'
??0CTaskSimplePause@@QAE@H@Z:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
xor eax, eax
mov dword ptr [esi], offset ??_7CTaskSimplePause@@6B@
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], eax
mov byte ptr [esi + 010h], al
mov byte ptr [esi + 011h], al
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 014h], eax
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
