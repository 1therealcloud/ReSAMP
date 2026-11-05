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
public _ZN9CMessages14AddBigMessageQEPtjt
public loc_69f3a8
public loc_69f3b0
public loc_69f3c0
public loc_69f3e5
public loc_69f44f
.text segment byte public use32 'CODE'
_ZN9CMessages14AddBigMessageQEPtjt:
sub esp, 0320h
push esi
mov esi, dword ptr [esp + 0328h]
push edi
push 0190h
lea eax, [esp + 0Ch]
push esi
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 014h]
push ecx
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
mov cl, byte ptr [esp + 018h]
add esp, 010h
test cl, cl
lea eax, [esp + 8]
je short loc_69f3b0
loc_69f3a8:
mov cl, byte ptr [eax + 1]
inc eax
test cl, cl
jne short loc_69f3a8
loc_69f3b0:
movzx edx, word ptr [esp + 0334h]
xor ecx, ecx
shl edx, 2
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69f3c0:
movsx eax, cx
add eax, edx
lea eax, [eax + eax*2]
shl eax, 4
mov edi, dword ptr [eax + unk_c1a970]
test edi, edi
je short loc_69f3e5
inc ecx
cmp cx, 4
jl short loc_69f3c0
pop edi
pop esi
add esp, 0320h
ret
loc_69f3e5:
cmp cx, 4
jge short loc_69f44f
movsx eax, cx
mov ecx, dword ptr [esp + 0330h]
add eax, edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
lea eax, [eax + eax*2]
shl eax, 4
mov dword ptr [eax + unk_c1a978], ecx
or ecx, 0FFFFFFFFh
mov dword ptr [eax + unk_c1a970], esi
mov word ptr [eax + unk_c1a974], 0
mov dword ptr [eax + unk_c1a97c], edx
mov dword ptr [eax + unk_c1a980], ecx
mov dword ptr [eax + unk_c1a984], ecx
mov dword ptr [eax + unk_c1a988], ecx
mov dword ptr [eax + unk_c1a98c], ecx
mov dword ptr [eax + unk_c1a990], ecx
mov dword ptr [eax + unk_c1a994], ecx
mov dword ptr [eax + unk_c1a998], 0
loc_69f44f:
pop edi
pop esi
add esp, 0320h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
