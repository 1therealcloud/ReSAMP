.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _currentJumptableVar:byte
extern _jumptableLabelCount:byte
extern _jumptableLabels:byte
extern _jumptableSize:byte
extern defaultJump:byte
extern defaultJumpFlag:byte
extern unk_a43cfc:byte
public _JT_FindLabelByValue
public loc_4703df
public loc_47040d
public loc_470411
public loc_47041d
public loc_470435
public loc_47044f
public loc_470454
public loc_470456
.text segment byte public use32 'CODE'
_JT_FindLabelByValue:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
xor ebp, ebp
mov dword ptr [edi], ebp
mov bl, byte ptr ds:[_jumptableLabelCount]
mov esi, dword ptr ds:[_currentJumptableVar]
mov byte ptr [esp + 014h], 0
dec bl
loc_4703df:
movzx ecx, byte ptr [esp + 014h]
movzx eax, bl
mov edx, eax
sub edx, ecx
cmp edx, 1
jle short loc_47041d
add eax, ecx
cdq
sub eax, edx
sar eax, 1
movzx ecx, al
mov ecx, dword ptr [ecx*8 + _jumptableLabels]
cmp esi, ecx
je short loc_470411
jle short loc_47040d
mov byte ptr [esp + 014h], al
jmp short loc_4703df
loc_47040d:
mov bl, al
jmp short loc_4703df
loc_470411:
movzx edx, al
mov eax, dword ptr [edx*8 + unk_a43cfc]
jmp short loc_470454
loc_47041d:
movzx eax, bl
shl eax, 3
cmp esi, dword ptr [eax + _jumptableLabels]
jne short loc_470435
mov ecx, dword ptr [eax + unk_a43cfc]
mov dword ptr [edi], ecx
jmp short loc_470456
loc_470435:
movzx eax, byte ptr [esp + 014h]
shl eax, 3
cmp esi, dword ptr [eax + _jumptableLabels]
jne short loc_47044f
mov edx, dword ptr [eax + unk_a43cfc]
mov dword ptr [edi], edx
jmp short loc_470456
loc_47044f:
mov eax, dword ptr ds:[defaultJump]
loc_470454:
mov dword ptr [edi], eax
loc_470456:
pop edi
pop esi
mov word ptr ds:[_jumptableSize], bp
mov dword ptr ds:[_currentJumptableVar], ebp
mov dword ptr ds:[defaultJump], ebp
mov word ptr ds:[_jumptableLabelCount], bp
pop ebp
mov byte ptr ds:[defaultJumpFlag], 0
pop ebx
ret
db 0FFh,090h,090h,090h
.text ends
end
