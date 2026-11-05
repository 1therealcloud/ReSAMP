.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CMessages13BriefMessagesE:byte
extern _ZN9CMessages13GxtStringCopyEPcS0_t:near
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
public _ZN9CMessages10AddMessageEPKcPtjtb
public loc_69f0e7
public loc_69f0ef
public loc_69f0f1
public loc_69f113
public loc_69f1d8
.text segment byte public use32 'CODE'
_ZN9CMessages10AddMessageEPKcPtjtb:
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
add esp, 010h
test cl, cl
lea eax, [esp + 4]
je short loc_69f0ef
loc_69f0e7:
mov cl, byte ptr [eax + 1]
inc eax
test cl, cl
jne short loc_69f0e7
loc_69f0ef:
xor ecx, ecx
loc_69f0f1:
movsx eax, cx
lea edx, [eax + eax*2]
shl edx, 4
mov eax, dword ptr [edx + unk_c1a7f0]
test eax, eax
je short loc_69f113
inc ecx
cmp cx, 8
jl short loc_69f0f1
pop esi
add esp, 0320h
ret
loc_69f113:
cmp cx, 8
jge near ptr loc_69f1d8
mov dx, word ptr [esp + 0330h]
movsx eax, cx
lea eax, [eax + eax*2]
shl eax, 4
mov word ptr [eax + unk_c1a7f4], dx
mov edx, dword ptr [esp + 032Ch]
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
mov dl, byte ptr [esp + 0334h]
mov dword ptr [eax + unk_c1a7f0], esi
mov dword ptr [eax + _ZN9CMessages13BriefMessagesE], 0
mov byte ptr [eax + unk_c1a81c], dl
jne short loc_69f1d8
test dl, dl
je short loc_69f1d8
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
loc_69f1d8:
pop esi
add esp, 0320h
ret
.text ends
end
