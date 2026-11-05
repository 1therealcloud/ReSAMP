.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CMessages13BriefMessagesE:byte
extern _ZN9CMessages13GxtStringCopyEPcS0_t:near
extern _ZN9CMessages20InsertStringInStringEPtS0_:near
extern _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_:near
extern _ZN9CMessages31InsertPlayerControlKeysInStringEPc:near
extern unk_c1a7f0:byte
extern unk_c1a7f4:byte
extern unk_c1a7f8:byte
extern unk_c1a7fc:byte
extern unk_c1a800:byte
extern unk_c1a804:byte
extern unk_c1a808:byte
extern unk_c1a80c:byte
extern unk_c1a810:byte
extern unk_c1a814:byte
extern unk_c1a81c:byte
public _ZN9CMessages25AddMessageJumpQWithStringEPtjtS0_b
public loc_69e9a0
public loc_69e9a8
public loc_69ea1f
.text segment byte public use32 'CODE'
_ZN9CMessages25AddMessageJumpQWithStringEPtjtS0_b:
sub esp, 0320h
push esi
mov esi, dword ptr [esp + 0328h]
push edi
push 0190h
lea eax, [esp + 0Ch]
push esi
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
mov edi, dword ptr [esp + 0344h]
lea ecx, [esp + 014h]
push edi
push ecx
call near ptr _ZN9CMessages20InsertStringInStringEPtS0_
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
mov cl, byte ptr [esp + 020h]
add esp, 018h
test cl, cl
lea eax, [esp + 8]
je short loc_69e9a8
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69e9a0:
mov cl, byte ptr [eax + 1]
inc eax
test cl, cl
jne short loc_69e9a0
loc_69e9a8:
mov ecx, dword ptr [esp + 0330h]
mov ax, word ptr [esp + 0334h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_c1a7f8], ecx
mov cl, byte ptr [esp + 033Ch]
test cl, cl
mov word ptr ds:[unk_c1a7f4], ax
mov eax, 0FFFFFFFFh
mov dword ptr ds:[unk_c1a7f0], esi
mov dword ptr ds:[unk_c1a7fc], edx
mov dword ptr ds:[unk_c1a800], eax
mov dword ptr ds:[unk_c1a804], eax
mov dword ptr ds:[unk_c1a808], eax
mov dword ptr ds:[unk_c1a80c], eax
mov dword ptr ds:[unk_c1a810], eax
mov dword ptr ds:[unk_c1a814], eax
mov dword ptr ds:[_ZN9CMessages13BriefMessagesE], edi
mov byte ptr ds:[unk_c1a81c], cl
je short loc_69ea1f
push edi
push eax
push eax
push eax
push eax
push eax
push eax
push esi
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
add esp, 020h
loc_69ea1f:
pop edi
pop esi
add esp, 0320h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
