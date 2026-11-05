.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts24InvisibilitySettingArrayE:byte
public sub_481200
public loc_481211
public loc_481225
public loc_481226
public loc_481230
public loc_481249
public loc_481253
public loc_481269
public loc_48126a
public loc_481274
public loc_48127e
public loc_48127f
.text segment byte public use32 'CODE'
sub_481200:
mov edx, dword ptr [esp + 4]
push ebx
mov bl, byte ptr [edx + 02Eh]
xor ecx, ecx
xor al, al
test bl, bl
jne short loc_48127f
push esi
loc_481211:
test al, al
jne short loc_481230
movzx esi, cx
cmp dword ptr [esi*4 + _ZN11CTheScripts24InvisibilitySettingArrayE], edx
jne short loc_481225
mov al, 1
jmp short loc_481226
loc_481225:
inc ecx
loc_481226:
cmp cx, 014h
jb short loc_481211
test al, al
je short loc_481249
loc_481230:
mov al, byte ptr [esp + 010h]
test al, al
je short loc_48127e
movzx eax, cx
pop esi
mov dword ptr [eax*4 + _ZN11CTheScripts24InvisibilitySettingArrayE], 0
pop ebx
ret
loc_481249:
mov cl, byte ptr [esp + 010h]
test cl, cl
jne short loc_48127e
xor ecx, ecx
loc_481253:
test al, al
jne short loc_481274
movzx esi, cx
mov ebx, dword ptr [esi*4 + _ZN11CTheScripts24InvisibilitySettingArrayE]
test ebx, ebx
jne short loc_481269
mov al, 1
jmp short loc_48126a
loc_481269:
inc ecx
loc_48126a:
cmp cx, 014h
jb short loc_481253
test al, al
je short loc_48127e
loc_481274:
movzx ecx, cx
mov dword ptr [ecx*4 + _ZN11CTheScripts24InvisibilitySettingArrayE], edx
loc_48127e:
pop esi
loc_48127f:
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
