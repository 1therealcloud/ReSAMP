.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CMessages13BriefMessagesE:byte
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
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
public _ZN9CMessages25AddMessageJumpQWithNumberEPtjtiiiiiib
public loc_69e540
public loc_69e548
public loc_69e5e0
.text segment byte public use32 'CODE'
_ZN9CMessages25AddMessageJumpQWithNumberEPtjtiiiiiib:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
sub esp, 0320h
push ebx
mov ebx, dword ptr [esp + 0340h]
push ebp
mov ebp, dword ptr [esp + 0340h]
push esi
mov esi, dword ptr [esp + 0350h]
push edi
mov edi, dword ptr [esp + 0350h]
lea eax, [esp + 010h]
push eax
mov eax, dword ptr [esp + 0338h]
push esi
push edi
push ebx
push ebp
push ecx
push edx
push eax
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
lea ecx, [esp + 030h]
push ecx
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
mov cl, byte ptr [esp + 034h]
add esp, 024h
test cl, cl
lea eax, [esp + 010h]
je short loc_69e548
nop
loc_69e540:
mov cl, byte ptr [eax + 1]
inc eax
test cl, cl
jne short loc_69e540
loc_69e548:
mov edx, dword ptr [esp + 0334h]
mov ax, word ptr [esp + 033Ch]
mov ecx, dword ptr [esp + 0338h]
mov dword ptr ds:[unk_c1a7f0], edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov word ptr ds:[unk_c1a7f4], ax
mov al, byte ptr [esp + 0358h]
test al, al
mov dword ptr ds:[unk_c1a7f8], ecx
mov ecx, dword ptr [esp + 0344h]
mov dword ptr ds:[unk_c1a7fc], edx
mov edx, dword ptr [esp + 0340h]
mov dword ptr ds:[unk_c1a800], edx
mov dword ptr ds:[unk_c1a804], ecx
mov dword ptr ds:[unk_c1a808], ebp
mov dword ptr ds:[unk_c1a80c], ebx
mov dword ptr ds:[unk_c1a810], edi
mov dword ptr ds:[unk_c1a814], esi
mov dword ptr ds:[_ZN9CMessages13BriefMessagesE], 0
mov byte ptr ds:[unk_c1a81c], al
je short loc_69e5e0
mov eax, dword ptr [esp + 0334h]
push 0
push esi
push edi
push ebx
push ebp
push ecx
push edx
push eax
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
add esp, 020h
loc_69e5e0:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0320h
ret
db 090h,090h,090h,090h,090h
.text ends
end
