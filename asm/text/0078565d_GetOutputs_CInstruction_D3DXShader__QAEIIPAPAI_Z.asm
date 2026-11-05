.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?GetOutputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
public loc_785689
public loc_785693
public loc_785698
public loc_78569a
public loc_7856b5
public loc_7856b9
public loc_7856c9
.text segment byte public use32 'CODE'
?GetOutputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z:
mov edx, dword ptr [ecx]
mov eax, edx
and eax, 0FF000000h
je short loc_785698
cmp eax, 030000000h
je short loc_785693
cmp eax, 035000000h
je short loc_785693
mov eax, edx
and eax, 0F0000000h
cmp eax, 040000000h
jne short loc_785689
push 4
pop eax
jmp short loc_78569a
loc_785689:
and edx, 0FFFFFFh
mov eax, edx
jmp short loc_78569a
loc_785693:
xor eax, eax
inc eax
jmp short loc_78569a
loc_785698:
xor eax, eax
loc_78569a:
mov edx, eax
imul edx, dword ptr [esp + 4]
push esi
lea esi, [edx + eax*1]
cmp esi, dword ptr [ecx + 0Ch]
jbe short loc_7856b9
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_7856b5
and dword ptr [eax], 0
loc_7856b5:
xor eax, eax
jmp short loc_7856c9
loc_7856b9:
mov esi, dword ptr [esp + 0Ch]
test esi, esi
je short loc_7856c9
mov ecx, dword ptr [ecx + 010h]
lea ecx, [ecx + edx*4]
mov dword ptr [esi], ecx
loc_7856c9:
pop esi
ret 8
.text ends
end
