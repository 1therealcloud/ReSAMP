.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexHandsignalAnim@@6B@:byte
extern _ZN12CTaskComplexC2Ev:near
public ??0CTaskComplexHandsignalAnim@@QAE@II@Z
.text segment byte public use32 'CODE'
??0CTaskComplexHandsignalAnim@@QAE@II@Z:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 0Ch], eax
and byte ptr [esi + 014h], 0F8h
mov dword ptr [esi], offset ??_7CTaskComplexHandsignalAnim@@6B@
mov dword ptr [esi + 010h], ecx
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
