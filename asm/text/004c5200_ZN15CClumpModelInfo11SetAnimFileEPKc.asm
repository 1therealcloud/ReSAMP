.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aNull:byte
extern strcasecmp:near
public _ZN15CClumpModelInfo11SetAnimFileEPKc
public loc_4c5220
public loc_4c5240
public loc_4c524a
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo11SetAnimFileEPKc:
push esi
mov esi, dword ptr [esp + 8]
push edi
push offset aNull
push esi
mov edi, ecx
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_4c524a
mov eax, esi
lea edx, [eax + 1]
nop
loc_4c5220:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_4c5220
sub eax, edx
inc eax
push eax
call near ptr _Znwj
add esp, 4
mov dword ptr [edi + 020h], eax
mov ecx, esi
mov edx, eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4c5240:
mov al, byte ptr [ecx]
inc ecx
mov byte ptr [edx], al
inc edx
test al, al
jne short loc_4c5240
loc_4c524a:
pop edi
pop esi
ret 4
db 090h
.text ends
end
