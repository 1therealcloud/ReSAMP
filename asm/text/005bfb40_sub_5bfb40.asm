.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aIt_bedroom:byte
extern aIt_kitchen:byte
extern aIt_lounge:byte
extern aIt_misc:byte
extern aIt_office:byte
extern aIt_shop:byte
public sub_5bfb40
public loc_5bfb5f
public loc_5bfb7b
public loc_5bfb97
public loc_5bfbb3
public loc_5bfbcf
.text segment byte public use32 'CODE'
sub_5bfb40:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, offset aIt_shop
mov esi, eax
mov ecx, 8
xor edx, edx
repe cmpsb
jne short loc_5bfb5f
pop edi
xor eax, eax
pop esi
ret 4
loc_5bfb5f:
mov edi, offset aIt_office
mov esi, eax
mov ecx, 0Ah
xor edx, edx
repe cmpsb
jne short loc_5bfb7b
pop edi
mov eax, 1
pop esi
ret 4
loc_5bfb7b:
mov edi, offset aIt_lounge
mov esi, eax
mov ecx, 0Ah
xor edx, edx
repe cmpsb
jne short loc_5bfb97
pop edi
mov eax, 2
pop esi
ret 4
loc_5bfb97:
mov edi, offset aIt_bedroom
mov esi, eax
mov ecx, 0Bh
xor edx, edx
repe cmpsb
jne short loc_5bfbb3
pop edi
mov eax, 3
pop esi
ret 4
loc_5bfbb3:
mov edi, offset aIt_kitchen
mov esi, eax
mov ecx, 0Bh
xor edx, edx
repe cmpsb
jne short loc_5bfbcf
pop edi
mov eax, 4
pop esi
ret 4
loc_5bfbcf:
mov esi, eax
xor eax, eax
mov edi, offset aIt_misc
mov ecx, 8
repe cmpsb
setne al
pop edi
pop esi
dec eax
and eax, 9
dec eax
ret 4
db 090h,090h,090h,090h
.text ends
end
