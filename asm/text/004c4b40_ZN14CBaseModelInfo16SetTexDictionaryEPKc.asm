.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
public _ZN14CBaseModelInfo16SetTexDictionaryEPKc
public loc_4c4b68
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfo16SetTexDictionaryEPKc:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov word ptr [esi + 0Ah], ax
jne short loc_4c4b68
push edi
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
add esp, 4
mov word ptr [esi + 0Ah], ax
loc_4c4b68:
pop edi
pop esi
ret 4
db 090h,090h,090h
.text ends
end
