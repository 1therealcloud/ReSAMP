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
public _ZN9CMessages15AddMessageJumpQEPKcPtjtb
public loc_69f217
public loc_69f21f
public loc_69f299
.text segment byte public use32 'CODE'
_ZN9CMessages15AddMessageJumpQEPKcPtjtb:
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
je short loc_69f21f
loc_69f217:
mov cl, byte ptr [eax + 1]
inc eax
test cl, cl
jne short loc_69f217
loc_69f21f:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [esp + 032Ch]
mov dx, word ptr [esp + 0330h]
mov dword ptr ds:[unk_c1a7fc], ecx
mov cl, byte ptr [esp + 0334h]
mov dword ptr ds:[unk_c1a7f8], eax
or eax, 0FFFFFFFFh
test cl, cl
mov dword ptr ds:[unk_c1a7f0], esi
mov word ptr ds:[unk_c1a7f4], dx
mov dword ptr ds:[unk_c1a800], eax
mov dword ptr ds:[unk_c1a804], eax
mov dword ptr ds:[unk_c1a808], eax
mov dword ptr ds:[unk_c1a80c], eax
mov dword ptr ds:[unk_c1a810], eax
mov dword ptr ds:[unk_c1a814], eax
mov dword ptr ds:[_ZN9CMessages13BriefMessagesE], 0
mov byte ptr ds:[unk_c1a81c], cl
je short loc_69f299
push 0
push eax
push eax
push eax
push eax
push eax
push eax
push esi
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
add esp, 020h
loc_69f299:
pop esi
add esp, 0320h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
