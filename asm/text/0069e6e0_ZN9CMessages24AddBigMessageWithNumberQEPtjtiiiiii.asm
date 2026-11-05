.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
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
public _ZN9CMessages24AddBigMessageWithNumberQEPtjtiiiiii
public loc_69e740
public loc_69e748
public loc_69e755
public loc_69e77b
public loc_69e7f3
.text segment byte public use32 'CODE'
_ZN9CMessages24AddBigMessageWithNumberQEPtjtiiiiii:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
sub esp, 0320h
push ebx
mov ebx, dword ptr [esp + 033Ch]
push ebp
mov ebp, dword ptr [esp + 0344h]
push esi
mov esi, dword ptr [esp + 0350h]
push edi
mov edi, dword ptr [esp + 0350h]
lea eax, [esp + 010h]
push eax
mov eax, dword ptr [esp + 0338h]
push esi
push edi
push ebp
push ebx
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
je short loc_69e748
nop
loc_69e740:
mov cl, byte ptr [eax + 1]
inc eax
test cl, cl
jne short loc_69e740
loc_69e748:
movzx edx, word ptr [esp + 033Ch]
xor ecx, ecx
shl edx, 2
loc_69e755:
movsx eax, cx
add eax, edx
lea eax, [eax + eax*2]
shl eax, 4
cmp dword ptr [eax + unk_c1a970], 0
je short loc_69e77b
inc ecx
cmp cx, 4
jl short loc_69e755
pop edi
pop esi
pop ebp
pop ebx
add esp, 0320h
ret
loc_69e77b:
cmp cx, 4
jge short loc_69e7f3
movsx eax, cx
mov ecx, dword ptr [esp + 0334h]
add eax, edx
mov edx, dword ptr [esp + 0338h]
lea eax, [eax + eax*2]
shl eax, 4
mov dword ptr [eax + unk_c1a978], edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + unk_c1a97c], edx
mov edx, dword ptr [esp + 0340h]
mov dword ptr [eax + unk_c1a970], ecx
xor ecx, ecx
mov dword ptr [eax + unk_c1a980], edx
mov edx, dword ptr [esp + 0344h]
mov word ptr [eax + unk_c1a974], cx
mov dword ptr [eax + unk_c1a984], edx
mov dword ptr [eax + unk_c1a988], ebx
mov dword ptr [eax + unk_c1a98c], ebp
mov dword ptr [eax + unk_c1a990], edi
mov dword ptr [eax + unk_c1a994], esi
mov dword ptr [eax + unk_c1a998], ecx
loc_69e7f3:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0320h
ret
db 090h,090h
.text ends
end
