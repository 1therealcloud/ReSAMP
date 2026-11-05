.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern unk_862b9c:byte
public sub_4f61e0
public loc_4f61f4
public loc_4f621a
public loc_4f6239
public loc_4f6259
public loc_4f6283
public loc_4f628e
.text segment byte public use32 'CODE'
sub_4f61e0:
mov al, byte ptr [ecx + 0A8h]
test al, al
je short loc_4f61f4
mov eax, dword ptr [esp + 4]
mov byte ptr [eax], 0
ret 8
loc_4f61f4:
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 010h]
mov cx, word ptr [eax + 045Ch]
test cx, cx
je short loc_4f621a
db 066h,081h,0F9h,0FFh,0FFh ; cmp cx, 0xffff
je short loc_4f621a
mov cl, byte ptr [eax + 036h]
and cl, 0F8h
cmp cl, 028h
jne short loc_4f628e
loc_4f621a:
mov ecx, dword ptr [eax + 0514h]
test ecx, ecx
jbe short loc_4f628e
test byte ptr [eax + 036h], 0F8h
je short loc_4f6283
mov edx, 02Ch
cmp ecx, edx
jbe short loc_4f6239
mov dword ptr [eax + 0514h], edx
loc_4f6239:
mov eax, dword ptr [esi + 010h]
cmp dword ptr [eax + 0514h], edx
jne short loc_4f6259
push 7
push 0
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov ecx, dword ptr [esi + 010h]
add esp, 8
mov byte ptr [ecx + 0518h], al
loc_4f6259:
mov eax, dword ptr [esi + 010h]
movzx edx, byte ptr [eax + 0518h]
mov ecx, dword ptr [eax + 0514h]
imul edx, edx, 02Ch
sub edx, ecx
mov al, byte ptr [edx + unk_862b9c]
test al, al
jne short loc_4f6283
mov eax, dword ptr [esp + 8]
mov byte ptr [eax], 0
pop esi
ret 8
loc_4f6283:
mov ecx, dword ptr [esp + 8]
mov byte ptr [ecx], 1
pop esi
ret 8
loc_4f628e:
mov edx, dword ptr [esp + 8]
mov byte ptr [edx], 0
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
