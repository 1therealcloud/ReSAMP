.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColModelD2Ev:near
extern _ZN9CColModeldlEPv:near
public _ZN14CBaseModelInfo8ShutdownEv
public loc_4c4d77
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfo8ShutdownEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push edi
call dword ptr [eax + 020h]
mov edi, dword ptr [esi + 014h]
test edi, edi
je short loc_4c4d77
mov al, byte ptr [esi + 012h]
test al, al
jns short loc_4c4d77
mov ecx, edi
call near ptr _ZN9CColModelD2Ev
push edi
call near ptr _ZN9CColModeldlEPv
add esp, 4
loc_4c4d77:
or byte ptr [esi + 012h], 080h
or eax, 0FFFFFFFFh
pop edi
mov dword ptr [esi + 014h], 0
mov word ptr [esi + 0Eh], ax
mov byte ptr [esi + 0Dh], 0
mov word ptr [esi + 010h], ax
mov word ptr [esi + 0Ah], ax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
