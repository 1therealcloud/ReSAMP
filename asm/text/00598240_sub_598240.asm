.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_598240
public loc_598250
public loc_598260
public loc_59826c
public loc_598273
public loc_598275
.text segment byte public use32 'CODE'
sub_598240:
mov eax, dword ptr [ecx + 0428Ch]
test eax, eax
push esi
push edi
je short loc_598273
mov edi, dword ptr [esp + 0Ch]
loc_598250:
movsx esi, byte ptr [eax + 036h]
xor ecx, ecx
test esi, esi
jle short loc_59826c
lea edx, [eax + 038h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_598260:
cmp dword ptr [edx], edi
je short loc_598275
inc ecx
add edx, 4
cmp ecx, esi
jl short loc_598260
loc_59826c:
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_598250
loc_598273:
xor eax, eax
loc_598275:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
