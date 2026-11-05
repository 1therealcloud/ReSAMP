.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ
public loc_76e6f8
public loc_76e717
public loc_76e731
public loc_76e736
public loc_76e737
public loc_76e73e
public loc_76e740
public loc_76e743
.text segment byte public use32 'CODE'
?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ:
push esi
push edi
mov edi, dword ptr [ecx + 4]
cmp dword ptr [ecx], edi
jae short loc_76e73e
loc_76e6f8:
mov eax, dword ptr [ecx]
mov dl, byte ptr [eax]
cmp dl, 0Ah
je short loc_76e743
cmp dl, 05Ch
jne short loc_76e736
lea esi, [eax + 1]
cmp esi, edi
jae short loc_76e717
cmp byte ptr [esi], 0Ah
jne short loc_76e717
add eax, 2
jmp short loc_76e731
loc_76e717:
cmp dl, 05Ch
jne short loc_76e736
lea edx, [eax + 2]
cmp edx, edi
jae short loc_76e736
cmp byte ptr [eax + 1], 0Dh
jne short loc_76e736
cmp byte ptr [edx], 0Ah
jne short loc_76e736
add eax, 3
loc_76e731:
inc dword ptr [ecx + 01Ch]
jmp short loc_76e737
loc_76e736:
inc eax
loc_76e737:
mov dword ptr [ecx], eax
cmp eax, dword ptr [ecx + 4]
jb short loc_76e6f8
loc_76e73e:
xor eax, eax
loc_76e740:
pop edi
pop esi
ret
loc_76e743:
xor eax, eax
inc eax
jmp short loc_76e740
.text ends
end
