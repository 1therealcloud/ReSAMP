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
public _ZN9CMessages20AddMessageWithStringEPcjtS0_b
public loc_69e850
public loc_69e858
public loc_69e860
public loc_69e883
public loc_69e944
.text segment byte public use32 'CODE'
_ZN9CMessages20AddMessageWithStringEPcjtS0_b:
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
je short loc_69e858
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69e850:
mov cl, byte ptr [eax + 1]
inc eax
test cl, cl
jne short loc_69e850
loc_69e858:
xor ecx, ecx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69e860:
movsx eax, cx
lea eax, [eax + eax*2]
shl eax, 4
mov edx, dword ptr [eax + unk_c1a7f0]
test edx, edx
je short loc_69e883
inc ecx
cmp cx, 8
jl short loc_69e860
pop edi
pop esi
add esp, 0320h
ret
loc_69e883:
cmp cx, 8
jge near ptr loc_69e944
mov dx, word ptr [esp + 0334h]
movsx eax, cx
lea eax, [eax + eax*2]
shl eax, 4
mov word ptr [eax + unk_c1a7f4], dx
mov edx, dword ptr [esp + 0330h]
mov dword ptr [eax + unk_c1a7f8], edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + unk_c1a7fc], edx
or edx, 0FFFFFFFFh
test cx, cx
mov dword ptr [eax + unk_c1a800], edx
mov dword ptr [eax + unk_c1a804], edx
mov dword ptr [eax + unk_c1a808], edx
mov dword ptr [eax + unk_c1a80c], edx
mov dword ptr [eax + unk_c1a810], edx
mov dword ptr [eax + unk_c1a814], edx
mov dl, byte ptr [esp + 033Ch]
mov dword ptr [eax + unk_c1a7f0], esi
mov dword ptr [eax + _ZN9CMessages13BriefMessagesE], edi
mov byte ptr [eax + unk_c1a81c], dl
jne short loc_69e944
test dl, dl
je short loc_69e944
mov eax, dword ptr ds:[_ZN9CMessages13BriefMessagesE]
mov ecx, dword ptr ds:[unk_c1a814]
mov edx, dword ptr ds:[unk_c1a810]
push eax
mov eax, dword ptr ds:[unk_c1a80c]
push ecx
mov ecx, dword ptr ds:[unk_c1a808]
push edx
mov edx, dword ptr ds:[unk_c1a804]
push eax
mov eax, dword ptr ds:[unk_c1a800]
push ecx
mov ecx, dword ptr ds:[unk_c1a7f0]
push edx
push eax
push ecx
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
add esp, 020h
loc_69e944:
pop edi
pop esi
add esp, 0320h
ret
db 090h,090h,090h
.text ends
end
