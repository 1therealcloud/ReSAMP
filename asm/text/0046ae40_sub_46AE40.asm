.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_46AE40
public loc_46ae50
public loc_46ae62
.text segment byte public use32 'CODE'
_sub_46AE40:
push ebx
push esi
mov eax, ecx
push edi
mov edi, dword ptr [esp + 010h]
mov esi, eax
mov edx, edi
sub esi, edi
nop
loc_46ae50:
mov bl, byte ptr [edx]
mov byte ptr [esi + edx*1], bl
inc edx
test bl, bl
jne short loc_46ae50
lea edx, [edi + 018h]
lea esi, [eax + 018h]
sub esi, edx
loc_46ae62:
mov bl, byte ptr [edx]
mov byte ptr [esi + edx*1], bl
inc edx
test bl, bl
jne short loc_46ae62
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
