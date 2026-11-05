.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral11GetATanOfXYEff:near
extern sub_423000:near
public sub_4237f0
public loc_42380a
public loc_423817
public loc_423823
public loc_423826
public loc_423830
public loc_423864
public loc_423867
.text segment byte public use32 'CODE'
sub_4237f0:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 041Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
push edi
lea ebx, [ecx + 030h]
jne short loc_42380a
lea ebx, [eax + 4]
loc_42380a:
mov edx, dword ptr [esi + 014h]
test edx, edx
lea edi, [edx + 030h]
jne short loc_423817
lea edi, [esi + 4]
loc_423817:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_423823
add ecx, 030h
jmp short loc_423826
loc_423823:
lea ecx, [eax + 4]
loc_423826:
test edx, edx
lea eax, [edx + 030h]
jne short loc_423830
lea eax, [esi + 4]
loc_423830:
fld dword ptr [ebx + 4]
sub esp, 8
fsub dword ptr [edi + 4]
fstp dword ptr [esp + 4]
fld dword ptr [ecx]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov eax, dword ptr [esi + 041Ch]
fstp dword ptr [esi + 09B4h]
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_423864
lea eax, [ecx + 030h]
jmp short loc_423867
loc_423864:
add eax, 4
loc_423867:
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [esi + 09A8h], eax
call near ptr sub_423000
add esp, 4
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
