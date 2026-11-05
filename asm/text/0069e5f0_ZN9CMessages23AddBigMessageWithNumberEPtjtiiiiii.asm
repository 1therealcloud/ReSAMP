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
public _ZN9CMessages23AddBigMessageWithNumberEPtjtiiiiii
public loc_69e651
public loc_69e659
.text segment byte public use32 'CODE'
_ZN9CMessages23AddBigMessageWithNumberEPtjtiiiiii:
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
mov dl, byte ptr [esp + 034h]
xor ecx, ecx
add esp, 024h
db 03Ah,0D1h ; cmp dl, cl
lea eax, [esp + 010h]
je short loc_69e659
loc_69e651:
mov dl, byte ptr [eax + 1]
inc eax
db 03Ah,0D1h ; cmp dl, cl
jne short loc_69e651
loc_69e659:
movzx eax, word ptr [esp + 033Ch]
mov edx, dword ptr [esp + 0334h]
lea eax, [eax + eax*2]
shl eax, 6
mov dword ptr [eax + unk_c1a970], edx
mov edx, dword ptr [esp + 0338h]
mov dword ptr [eax + unk_c1a978], edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + unk_c1a97c], edx
mov edx, dword ptr [esp + 0340h]
mov dword ptr [eax + unk_c1a990], edi
pop edi
mov dword ptr [eax + unk_c1a994], esi
pop esi
mov dword ptr [eax + unk_c1a980], edx
mov edx, dword ptr [esp + 033Ch]
mov dword ptr [eax + unk_c1a988], ebp
pop ebp
mov dword ptr [eax + unk_c1a98c], ebx
mov word ptr [eax + unk_c1a974], cx
mov dword ptr [eax + unk_c1a984], edx
mov dword ptr [eax + unk_c1a998], ecx
pop ebx
add esp, 0320h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
