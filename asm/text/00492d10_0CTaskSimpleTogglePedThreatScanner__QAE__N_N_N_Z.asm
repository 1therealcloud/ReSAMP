.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleTogglePedThreatScanner@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
public ??0CTaskSimpleTogglePedThreatScanner@@QAE@_N_N_N@Z
.text segment byte public use32 'CODE'
??0CTaskSimpleTogglePedThreatScanner@@QAE@_N_N_N@Z:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esp + 8]
mov cl, byte ptr [esp + 0Ch]
mov dl, byte ptr [esp + 010h]
mov byte ptr [esi + 8], al
mov dword ptr [esi], offset ??_7CTaskSimpleTogglePedThreatScanner@@6B@
mov byte ptr [esi + 9], cl
mov byte ptr [esi + 0Ah], dl
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
