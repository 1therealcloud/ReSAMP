.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_41BF10
public loc_41bf20
public loc_41bf2f
public loc_41bf40
.text segment byte public use32 'CODE'
dummy_41BF10:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
xor edi, edi
lea esi, [ecx + 010h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_41bf20:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_41bf2f
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp ebx, eax
je short loc_41bf40
loc_41bf2f:
inc edi
add esi, 4
cmp edi, 8
jl short loc_41bf20
pop edi
pop esi
xor al, al
pop ebx
ret 4
loc_41bf40:
pop edi
pop esi
mov al, 1
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
