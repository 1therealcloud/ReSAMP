.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern apCarsToKeep:byte
extern unk_96907c:byte
public sub_423de0
public loc_423df0
public loc_423e10
public loc_423e30
public loc_423e48
public loc_423e6e
public loc_423e7f
.text segment byte public use32 'CODE'
sub_423de0:
push ebx
mov ebx, dword ptr [esp + 8]
xor eax, eax
jmp short loc_423df0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_423df0:
movsx ecx, ax
cmp ebx, dword ptr [ecx*4 + apCarsToKeep]
je short loc_423e6e
inc eax
db 066h,03Dh,02h,00h ; cmp ax, 2
jl short loc_423df0
xor eax, eax
jmp short loc_423e10
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_423e10:
movsx ecx, ax
mov edx, dword ptr [ecx*4 + apCarsToKeep]
test edx, edx
je short loc_423e7f
inc eax
db 066h,03Dh,02h,00h ; cmp ax, 2
jl short loc_423e10
push esi
push edi
or esi, 0FFFFFFFFh
xor edi, edi
xor eax, eax
xor edx, edx
loc_423e30:
mov ecx, dword ptr [edx + apCarsToKeep]
test ecx, ecx
je short loc_423e48
mov ecx, dword ptr [edx + unk_96907c]
cmp ecx, esi
jae short loc_423e48
mov edi, eax
mov esi, ecx
loc_423e48:
inc eax
add edx, 4
db 066h,03Dh,02h,00h ; cmp ax, 2
jl short loc_423e30
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
movsx eax, di
pop edi
shl eax, 2
pop esi
mov dword ptr [eax + apCarsToKeep], ebx
mov dword ptr [eax + unk_96907c], ecx
pop ebx
ret
loc_423e6e:
movsx edx, ax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [edx*4 + unk_96907c], eax
pop ebx
ret
loc_423e7f:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
movsx eax, ax
shl eax, 2
mov dword ptr [eax + apCarsToKeep], ebx
mov dword ptr [eax + unk_96907c], edx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
