.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CDecision4FromERKS_
public loc_6006d0
.text segment byte public use32 'CODE'
_ZN9CDecision4FromERKS_:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
lea ebp, [edi + 031h]
lea edx, [edi + 01Ah]
lea esi, [ecx + 030h]
lea eax, [ecx + 018h]
sub edi, ecx
mov ecx, 6
jmp short loc_6006d0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6006d0:
mov ebx, dword ptr [edx - 01Ah]
mov dword ptr [eax - 018h], ebx
mov bl, byte ptr [edi + eax*1]
mov byte ptr [eax], bl
mov bl, byte ptr [edx - 1]
mov byte ptr [eax + 1], bl
mov bl, byte ptr [edx]
mov byte ptr [eax + 2], bl
mov bl, byte ptr [edx + 1]
mov byte ptr [eax + 3], bl
mov bl, byte ptr [edi + esi*1]
mov byte ptr [esi], bl
mov bl, byte ptr [ebp]
mov byte ptr [esi + 1], bl
add eax, 4
add edx, 4
add esi, 2
add ebp, 2
dec ecx
jne short loc_6006d0
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
