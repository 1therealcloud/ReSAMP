.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CMessages13GxtStringCopyEPcS0_t:near
extern _ZN9CMessages31InsertPlayerControlKeysInStringEPc:near
extern unk_c1a970:byte
extern unk_c1a974:byte
extern unk_c1a978:byte
extern unk_c1a97c:byte
extern unk_c1a980:byte
extern unk_c1a984:byte
extern unk_c1a988:byte
extern unk_c1a98c:byte
extern unk_c1a990:byte
extern unk_c1a994:byte
extern unk_c1a998:byte
public _ZN9CMessages13AddBigMessageEPtjt
public loc_69f2f0
public loc_69f2f8
.text segment byte public use32 'CODE'
_ZN9CMessages13AddBigMessageEPtjt:
sub esp, 0320h
push esi
mov esi, dword ptr [esp + 0328h]
push 0190h
lea eax, [esp + 8]
push esi
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 010h]
push ecx
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
mov cl, byte ptr [esp + 014h]
xor edx, edx
add esp, 010h
db 03Ah,0CAh ; cmp cl, dl
lea eax, [esp + 4]
je short loc_69f2f8
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_69f2f0:
mov cl, byte ptr [eax + 1]
inc eax
db 03Ah,0CAh ; cmp cl, dl
jne short loc_69f2f0
loc_69f2f8:
movzx eax, word ptr [esp + 0330h]
mov ecx, dword ptr [esp + 032Ch]
lea eax, [eax + eax*2]
shl eax, 6
mov dword ptr [eax + unk_c1a978], ecx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + unk_c1a97c], ecx
or ecx, 0FFFFFFFFh
mov dword ptr [eax + unk_c1a970], esi
mov word ptr [eax + unk_c1a974], dx
mov dword ptr [eax + unk_c1a980], ecx
mov dword ptr [eax + unk_c1a984], ecx
mov dword ptr [eax + unk_c1a988], ecx
mov dword ptr [eax + unk_c1a98c], ecx
mov dword ptr [eax + unk_c1a990], ecx
mov dword ptr [eax + unk_c1a994], ecx
mov dword ptr [eax + unk_c1a998], edx
pop esi
add esp, 0320h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
