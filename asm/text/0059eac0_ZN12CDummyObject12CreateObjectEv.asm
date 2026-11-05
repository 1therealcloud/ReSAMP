.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts16ScriptsForBrainsE:byte
extern _ZN17CScriptsForBrains27CheckIfNewEntityNeedsScriptEP7CEntityaP13CPedGenerator:near
extern _ZN7CObject6CreateEP12CDummyObject:near
public _ZN12CDummyObject12CreateObjectEv
public loc_59eaed
.text segment byte public use32 'CODE'
_ZN12CDummyObject12CreateObjectEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 01Ch]
push edi
or eax, 02000h
push esi
mov dword ptr [esi + 01Ch], eax
call near ptr _ZN7CObject6CreateEP12CDummyObject
mov ecx, dword ptr [esi + 01Ch]
mov edi, eax
and ecx, 0FFFFDFFFh
add esp, 4
test edi, edi
mov dword ptr [esi + 01Ch], ecx
jne short loc_59eaed
pop edi
pop esi
ret
loc_59eaed:
push 0
push 1
push edi
mov ecx, offset _ZN11CTheScripts16ScriptsForBrainsE
call near ptr _ZN17CScriptsForBrains27CheckIfNewEntityNeedsScriptEP7CEntityaP13CPedGenerator
and dword ptr [esi + 01Ch], 0FFFFFF7Eh
mov eax, dword ptr [esi + 030h]
mov dword ptr [edi + 030h], eax
mov eax, edi
pop edi
mov dword ptr [esi + 030h], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
