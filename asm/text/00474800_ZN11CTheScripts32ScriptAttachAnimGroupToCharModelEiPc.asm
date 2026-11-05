.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
public _ZN11CTheScripts32ScriptAttachAnimGroupToCharModelEiPc
public loc_47482e
.text segment byte public use32 'CODE'
_ZN11CTheScripts32ScriptAttachAnimGroupToCharModelEiPc:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 038h]
mov ebx, dword ptr [esp + 014h]
push ebx
mov edi, eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 4
cmp edi, eax
jne short loc_47482e
pop edi
pop esi
xor al, al
pop ebx
ret
loc_47482e:
mov eax, dword ptr [esi]
push ebx
mov ecx, esi
call dword ptr [eax + 030h]
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 034h]
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
