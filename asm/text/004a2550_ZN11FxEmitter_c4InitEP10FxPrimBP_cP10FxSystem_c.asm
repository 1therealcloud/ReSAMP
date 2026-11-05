.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11FxEmitter_c4InitEP10FxPrimBP_cP10FxSystem_c
.text segment byte public use32 'CODE'
_ZN11FxEmitter_c4InitEP10FxPrimBP_cP10FxSystem_c:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 010h], 0
mov al, 1
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
