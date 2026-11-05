.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public sub_4afdd0
public loc_4afe5b
public loc_4afe67
.text segment byte public use32 'CODE'
sub_4afdd0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 038h]
mov dword ptr [ecx + 038h], edx
push ebx
push esi
push edi
lea esi, [ecx + 038h]
lea edx, [eax + 0Ch]
mov ebx, dword ptr [edx]
lea edi, [ecx + 0Ch]
mov dword ptr [edi], ebx
mov ebx, dword ptr [edx + 4]
mov dword ptr [edi + 4], ebx
mov edx, dword ptr [edx + 8]
mov dword ptr [edi + 8], edx
lea edx, [eax + 018h]
mov ebx, dword ptr [edx]
lea edi, [ecx + 018h]
mov dword ptr [edi], ebx
mov ebx, dword ptr [edx + 4]
mov dword ptr [edi + 4], ebx
mov edx, dword ptr [edx + 8]
mov dword ptr [edi + 8], edx
mov edx, dword ptr [eax + 024h]
mov bl, byte ptr [ecx + 035h]
mov dword ptr [ecx + 024h], edx
mov edx, dword ptr [eax + 028h]
mov dword ptr [ecx + 028h], edx
mov dl, byte ptr [eax + 036h]
mov byte ptr [ecx + 036h], dl
mov dl, byte ptr [eax + 034h]
mov byte ptr [ecx + 034h], dl
mov edx, dword ptr [eax + 02Ch]
mov dword ptr [ecx + 02Ch], edx
mov edx, dword ptr [eax + 030h]
mov dword ptr [ecx + 030h], edx
mov dl, byte ptr [eax + 035h]
lea edi, [ecx + 030h]
shl dl, 7
sar dl, 7
xor dl, bl
and dl, 1
xor bl, dl
mov byte ptr [ecx + 035h], bl
mov al, byte ptr [eax + 037h]
mov byte ptr [ecx + 037h], al
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4afe5b
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4afe5b:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_4afe67
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4afe67:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
