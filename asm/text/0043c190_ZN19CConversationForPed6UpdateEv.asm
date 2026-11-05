.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _Z13FindPlayerPedi:near
extern _ZN14CConversations10AwkwardSayEiP4CPed:near
extern _ZN19CConversationForPed33IsPlayerInPositionForConversationEb:near
extern _ZN4CPad22ConversationNoJustDownEv:near
extern _ZN4CPad23ConversationYesJustDownEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CMessages10AddMessageEPKcPtjtb:near
extern _ZN9CMessages15AddMessageJumpQEPKcPtjtb:near
extern _ZN9CMessages22ClearSmallMessagesOnlyEv:near
extern gString:byte
extern unk_8594e0:byte
extern unk_8594e4:byte
extern unk_969570:byte
extern unk_969578:byte
extern unk_96957a:byte
extern unk_96957c:byte
extern unk_969580:byte
extern unk_969584:byte
public _ZN19CConversationForPed6UpdateEv
public loc_43c218
public loc_43c243
public loc_43c28f
public loc_43c29f
public loc_43c2d2
public loc_43c308
public loc_43c339
public loc_43c378
public loc_43c3c4
public loc_43c3d4
public loc_43c40a
public loc_43c43f
public loc_43c470
public loc_43c4a7
public loc_43c4ba
public loc_43c4c6
public loc_43c4fc
public loc_43c52d
public loc_43c54d
public loc_43c55d
public loc_43c587
public loc_43c58e
.text segment byte public use32 'CODE'
_ZN19CConversationForPed6UpdateEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
je near ptr loc_43c587
mov al, byte ptr [esi + 018h]
test al, al
je near ptr loc_43c587
push 0
call near ptr _ZN19CConversationForPed33IsPlayerInPositionForConversationEb
test al, al
je near ptr loc_43c587
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 02710h
cmp eax, ecx
push edi
ja near ptr loc_43c4c6
cmp dword ptr [esi + 014h], 1
jne short loc_43c218
mov edx, dword ptr [esi + 0Ch]
add edx, 0FA0h
cmp eax, edx
ja near ptr loc_43c4c6
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad22ConversationNoJustDownEv
test al, al
jne near ptr loc_43c4c6
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad23ConversationYesJustDownEv
test al, al
jne near ptr loc_43c4c6
loc_43c218:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0190h
cmp ecx, eax
jbe near ptr loc_43c55d
mov eax, dword ptr [esi + 014h]
cmp eax, 2
je short loc_43c243
cmp eax, 3
je short loc_43c243
test eax, eax
jne near ptr loc_43c55d
loc_43c243:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad22ConversationNoJustDownEv
test al, al
je near ptr loc_43c378
mov eax, dword ptr [esi + 4]
lea ecx, [eax + eax*2]
cmp word ptr [ecx*8 + unk_96957a], 0
jl near ptr loc_43c378
mov al, byte ptr [esi + 019h]
test al, al
jne short loc_43c2d2
call near ptr _ZN9CMessages22ClearSmallMessagesOnlyEv
mov eax, dword ptr [esi + 4]
lea ecx, [eax + eax*2]
lea ecx, [ecx*8 + unk_969570]
mov edx, offset gString
loc_43c28f:
mov al, byte ptr [ecx]
inc ecx
mov byte ptr [edx], al
inc edx
test al, al
jne short loc_43c28f
mov edi, offset gString
dec edi
loc_43c29f:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_43c29f
mov dx, word ptr ds:[unk_8594e4]
push 1
push 3
push 0FA0h
push offset gString
mov ecx, offset TheText
mov word ptr [edi], dx
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages15AddMessageJumpQEPKcPtjtb
add esp, 010h
loc_43c2d2:
mov eax, dword ptr [esi + 4]
lea eax, [eax + eax*2]
mov ecx, dword ptr [eax*8 + unk_969584]
test ecx, ecx
jle short loc_43c308
db 068h,00h,00h,00h,00h ; push 0
push 0
push 0
push 03F800000h
movzx eax, cx
push 0
push eax
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed3SayEtjfhhh
loc_43c308:
mov eax, dword ptr [esi + 4]
lea ecx, [eax + eax*2]
mov eax, dword ptr [ecx*8 + unk_969584]
test eax, eax
jge short loc_43c339
push -1
call near ptr _Z13FindPlayerPedi
push eax
mov eax, dword ptr [esi + 4]
lea edx, [eax + eax*2]
mov eax, dword ptr [edx*8 + unk_969584]
neg eax
push eax
call near ptr _ZN14CConversations10AwkwardSayEiP4CPed
add esp, 0Ch
loc_43c339:
mov eax, dword ptr [esi + 4]
lea ecx, [eax + eax*2]
movsx edx, word ptr [ecx*8 + unk_96957a]
mov dword ptr [esi + 4], edx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0Ch], eax
mov al, byte ptr [esi + 019h]
test al, al
jne near ptr loc_43c4ba
push 1
mov eax, edx
push 1
lea ecx, [eax + eax*2]
push 0FA0h
lea edx, [ecx*8 + unk_969570]
push edx
jmp near ptr loc_43c4a7
loc_43c378:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad23ConversationYesJustDownEv
test al, al
je near ptr loc_43c55d
mov eax, dword ptr [esi + 4]
lea eax, [eax + eax*2]
cmp word ptr [eax*8 + unk_969578], 0
jl near ptr loc_43c55d
mov al, byte ptr [esi + 019h]
test al, al
jne short loc_43c40a
call near ptr _ZN9CMessages22ClearSmallMessagesOnlyEv
mov eax, dword ptr [esi + 4]
lea ecx, [eax + eax*2]
lea ecx, [ecx*8 + unk_969570]
mov edx, offset gString
loc_43c3c4:
mov al, byte ptr [ecx]
inc ecx
mov byte ptr [edx], al
inc edx
test al, al
jne short loc_43c3c4
mov edi, offset gString
dec edi
loc_43c3d4:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_43c3d4
mov cx, word ptr ds:[unk_8594e0]
push 1
db 068h,03h,00h,00h,00h ; push 3
push 0FA0h
mov word ptr [edi], cx
push offset gString
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages15AddMessageJumpQEPKcPtjtb
add esp, 010h
loc_43c40a:
mov eax, dword ptr [esi + 4]
lea eax, [eax + eax*2]
mov ecx, dword ptr [eax*8 + unk_969580]
test ecx, ecx
jle short loc_43c43f
push 0
push 0
xor edx, edx
push 0
mov dx, cx
push 03F800000h
push 0
push edx
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed3SayEtjfhhh
loc_43c43f:
mov eax, dword ptr [esi + 4]
lea eax, [eax + eax*2]
mov ecx, dword ptr [eax*8 + unk_969580]
test ecx, ecx
jge short loc_43c470
push -1
call near ptr _Z13FindPlayerPedi
push eax
mov eax, dword ptr [esi + 4]
lea ecx, [eax + eax*2]
mov edx, dword ptr [ecx*8 + unk_969580]
neg edx
push edx
call near ptr _ZN14CConversations10AwkwardSayEiP4CPed
add esp, 0Ch
loc_43c470:
mov eax, dword ptr [esi + 4]
lea eax, [eax + eax*2]
movsx ecx, word ptr [eax*8 + unk_969578]
mov al, byte ptr [esi + 019h]
test al, al
mov dword ptr [esi + 4], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0Ch], edx
jne short loc_43c4ba
push 1
mov eax, ecx
push 1
lea eax, [eax + eax*2]
push 0FA0h
lea ecx, [eax*8 + unk_969570]
push ecx
loc_43c4a7:
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
loc_43c4ba:
mov dword ptr [esi + 014h], 1
jmp near ptr loc_43c55d
loc_43c4c6:
mov al, byte ptr [esi + 019h]
test al, al
jne short loc_43c4fc
call near ptr _ZN9CMessages22ClearSmallMessagesOnlyEv
mov eax, dword ptr [esi + 4]
push 1
push 1
lea edx, [eax + eax*2]
push 0FA0h
lea eax, [edx*8 + unk_969570]
push eax
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages15AddMessageJumpQEPKcPtjtb
add esp, 010h
loc_43c4fc:
mov eax, dword ptr [esi + 4]
lea eax, [eax + eax*2]
mov ecx, dword ptr [eax*8 + unk_96957c]
test ecx, ecx
jle short loc_43c52d
push 0
push 0
xor ecx, ecx
mov cx, word ptr [eax*8 + unk_96957c]
push 0
push 03F800000h
push 0
push ecx
mov ecx, dword ptr [esi + 8]
call near ptr _ZN4CPed3SayEtjfhhh
loc_43c52d:
mov eax, dword ptr [esi + 4]
lea edx, [eax + eax*2]
mov eax, dword ptr [edx*8 + unk_96957c]
test eax, eax
jge short loc_43c54d
mov ecx, dword ptr [esi + 8]
push ecx
neg eax
push eax
call near ptr _ZN14CConversations10AwkwardSayEiP4CPed
add esp, 8
loc_43c54d:
mov dword ptr [esi + 014h], 2
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0Ch], edx
loc_43c55d:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 010h], eax
cmp dword ptr [esi + 014h], 2
pop edi
jne short loc_43c58e
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 0FA0h
cmp eax, ecx
jbe short loc_43c58e
mov dword ptr [esi + 014h], 3
pop esi
ret
loc_43c587:
mov dword ptr [esi + 014h], 0
loc_43c58e:
pop esi
ret
.text ends
end
