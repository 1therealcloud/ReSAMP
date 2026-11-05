.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN6List_c13GetItemOffsetEhi
public loc_4a9024
public loc_4a9033
public loc_4a9040
public loc_4a904e
public loc_4a9050
.text segment byte public use32 'CODE'
_ZN6List_c13GetItemOffsetEhi:
mov al, byte ptr [esp + 4]
test al, al
mov edx, dword ptr [esp + 8]
je short loc_4a9033
mov eax, dword ptr [ecx]
xor ecx, ecx
test edx, edx
jle short loc_4a9050
loc_4a9024:
test eax, eax
je short loc_4a904e
mov eax, dword ptr [eax + 4]
inc ecx
cmp ecx, edx
jl short loc_4a9024
ret 8
loc_4a9033:
mov eax, dword ptr [ecx + 4]
xor ecx, ecx
test edx, edx
jle short loc_4a9050
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4a9040:
test eax, eax
je short loc_4a904e
mov eax, dword ptr [eax]
inc ecx
cmp ecx, edx
jl short loc_4a9040
ret 8
loc_4a904e:
xor eax, eax
loc_4a9050:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
