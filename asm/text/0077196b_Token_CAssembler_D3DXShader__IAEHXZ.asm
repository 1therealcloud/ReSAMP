.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?DecodeOpcode@CAssembler@D3DXShader@@IAEHPAUD3DXTOKEN@2@@Z:near
extern ?GetToken@CPreProcessor@D3DXShader@@QAEJPAUD3DXTOKEN@2@@Z:near
extern aEntrypoint:byte
extern aFalse:byte
extern aTrue:byte
public ?Token@CAssembler@D3DXShader@@IAEHXZ
public loc_771976
public loc_771987
public loc_77199d
public loc_7719a2
public loc_7719a5
public loc_7719aa
public loc_7719af
public loc_7719cf
public loc_7719d6
public loc_7719e2
public loc_7719fc
public loc_771a13
public loc_771a2a
public loc_771a3d
.text segment byte public use32 'CODE'
?Token@CAssembler@D3DXShader@@IAEHXZ:
push ebx
push ebp
push esi
mov ebx, ecx
push edi
lea ebp, [ebx + 010h]
jmp short loc_771987
loc_771976:
mov eax, dword ptr [ebp]
cmp eax, 9
jle short loc_7719af
sub eax, 0Ah
je short loc_7719a5
dec eax
dec eax
jne short loc_7719a2
loc_771987:
mov ecx, dword ptr [ebx + 4]
push ebp
call near ptr ?GetToken@CPreProcessor@D3DXShader@@QAEJPAUD3DXTOKEN@2@@Z
test eax, eax
jge short loc_771976
xor ecx, ecx
inc ecx
mov dword ptr [ebx + 04Ch], ecx
mov dword ptr [ebx + 050h], ecx
loc_77199d:
or eax, 0FFFFFFFFh
jmp short loc_7719aa
loc_7719a2:
dec eax
je short loc_77199d
loc_7719a5:
mov eax, 0110h
loc_7719aa:
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7719af:
je short loc_7719e2
test eax, eax
je short loc_7719a5
xor ecx, ecx
inc ecx
cmp eax, ecx
je short loc_7719d6
jle short loc_7719a5
cmp eax, 4
jle short loc_7719cf
cmp eax, 8
jg short loc_7719a5
mov eax, 010Fh
jmp short loc_7719aa
loc_7719cf:
mov eax, 010Eh
jmp short loc_7719aa
loc_7719d6:
cmp byte ptr [ebx + 019h], 0
jne short loc_7719a5
movsx eax, byte ptr [ebx + 018h]
jmp short loc_7719aa
loc_7719e2:
mov eax, dword ptr [ebx + 018h]
mov edi, offset aEntrypoint
mov esi, eax
push 0Bh
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7719fc
mov eax, 0101h
jmp short loc_7719aa
loc_7719fc:
push 5
mov edi, offset aTrue
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_771a13
mov eax, 0111h
jmp short loc_7719aa
loc_771a13:
mov esi, eax
push 6
mov edi, offset aFalse
pop ecx
xor eax, eax
repe cmpsb
jne short loc_771a2a
mov eax, 0112h
jmp short loc_7719aa
loc_771a2a:
cmp dword ptr [ebx + 038h], -1
je short loc_771a3d
push ebp
mov ecx, ebx
call near ptr ?DecodeOpcode@CAssembler@D3DXShader@@IAEHPAUD3DXTOKEN@2@@Z
jmp near ptr loc_7719aa
loc_771a3d:
mov eax, 010Dh
jmp near ptr loc_7719aa
.text ends
end
