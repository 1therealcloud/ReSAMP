.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColModelD2Ev:near
extern _ZN9CColModeldlEPv:near
public _ZN14CBaseModelInfo20DeleteCollisionModelEv
public loc_4c4c62
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfo20DeleteCollisionModelEv:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 014h]
test edi, edi
je short loc_4c4c62
mov al, byte ptr [esi + 012h]
test al, al
jns short loc_4c4c62
mov ecx, edi
call near ptr _ZN9CColModelD2Ev
push edi
call near ptr _ZN9CColModeldlEPv
add esp, 4
loc_4c4c62:
pop edi
mov dword ptr [esi + 014h], 0
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
