.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CPlayerPedDataaSERKS_:near
public _ZN11CPlayerInfoaSERKS_
public loc_45e1b6
.text segment byte public use32 'CODE'
_ZN11CPlayerInfoaSERKS_:
push ebp
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi]
mov esi, ecx
lea ecx, [edi + 4]
push ecx
lea ecx, [esi + 4]
mov dword ptr [esi], eax
call near ptr _ZN14CPlayerPedDataaSERKS_
mov edx, dword ptr [edi + 0B0h]
mov dword ptr [esi + 0B0h], edx
mov eax, dword ptr [edi + 0B4h]
mov dword ptr [esi + 0B4h], eax
mov ecx, dword ptr [edi + 0B8h]
mov dword ptr [esi + 0B8h], ecx
mov edx, dword ptr [edi + 0BCh]
mov dword ptr [esi + 0BCh], edx
mov eax, dword ptr [edi + 0C0h]
mov dword ptr [esi + 0C0h], eax
mov ecx, dword ptr [edi + 0C4h]
mov dword ptr [esi + 0C4h], ecx
mov edx, dword ptr [edi + 0C8h]
mov dword ptr [esi + 0C8h], edx
mov eax, dword ptr [edi + 0CCh]
mov dword ptr [esi + 0CCh], eax
mov ecx, dword ptr [edi + 0D0h]
mov dword ptr [esi + 0D0h], ecx
mov dl, byte ptr [edi + 0D4h]
mov byte ptr [esi + 0D4h], dl
mov al, byte ptr [edi + 0D5h]
mov byte ptr [esi + 0D5h], al
mov ecx, dword ptr [edi + 0D8h]
mov dword ptr [esi + 0D8h], ecx
mov dl, byte ptr [edi + 0DCh]
mov byte ptr [esi + 0DCh], dl
mov al, byte ptr [edi + 0DDh]
mov byte ptr [esi + 0DDh], al
mov cl, byte ptr [edi + 0DEh]
mov byte ptr [esi + 0DEh], cl
mov dl, byte ptr [edi + 0DFh]
mov byte ptr [esi + 0DFh], dl
mov eax, dword ptr [edi + 0E0h]
mov dword ptr [esi + 0E0h], eax
mov ecx, dword ptr [edi + 0E4h]
mov dword ptr [esi + 0E4h], ecx
mov edx, dword ptr [edi + 0E8h]
mov dword ptr [esi + 0E8h], edx
mov eax, dword ptr [edi + 0ECh]
mov dword ptr [esi + 0ECh], eax
mov ecx, dword ptr [edi + 0F0h]
mov dword ptr [esi + 0F0h], ecx
mov edx, dword ptr [edi + 0F4h]
mov dword ptr [esi + 0F4h], edx
mov eax, dword ptr [edi + 0F8h]
mov dword ptr [esi + 0F8h], eax
mov ecx, dword ptr [edi + 0FCh]
mov dword ptr [esi + 0FCh], ecx
mov edx, dword ptr [edi + 0100h]
mov dword ptr [esi + 0100h], edx
mov eax, dword ptr [edi + 0104h]
mov dword ptr [esi + 0104h], eax
mov ecx, dword ptr [edi + 0108h]
mov dword ptr [esi + 0108h], ecx
mov edx, dword ptr [edi + 010Ch]
mov dword ptr [esi + 010Ch], edx
mov eax, dword ptr [edi + 0110h]
mov dword ptr [esi + 0110h], eax
mov ecx, dword ptr [edi + 0114h]
mov dword ptr [esi + 0114h], ecx
mov edx, dword ptr [edi + 0118h]
mov dword ptr [esi + 0118h], edx
mov eax, dword ptr [edi + 011Ch]
mov dword ptr [esi + 011Ch], eax
mov ecx, dword ptr [edi + 0120h]
mov dword ptr [esi + 0120h], ecx
mov edx, dword ptr [edi + 0124h]
mov dword ptr [esi + 0124h], edx
mov eax, dword ptr [edi + 0128h]
mov dword ptr [esi + 0128h], eax
mov ecx, dword ptr [edi + 012Ch]
mov dword ptr [esi + 012Ch], ecx
mov dx, word ptr [edi + 0130h]
mov word ptr [esi + 0130h], dx
mov eax, dword ptr [edi + 0134h]
mov dword ptr [esi + 0134h], eax
mov ecx, dword ptr [edi + 0138h]
mov dword ptr [esi + 0138h], ecx
mov edx, dword ptr [edi + 013Ch]
mov dword ptr [esi + 013Ch], edx
mov eax, dword ptr [edi + 0140h]
mov dword ptr [esi + 0140h], eax
mov cx, word ptr [edi + 0144h]
mov word ptr [esi + 0144h], cx
mov edx, dword ptr [edi + 0148h]
mov dword ptr [esi + 0148h], edx
mov al, byte ptr [edi + 014Ch]
mov byte ptr [esi + 014Ch], al
mov cl, byte ptr [edi + 014Dh]
mov byte ptr [esi + 014Dh], cl
mov dl, byte ptr [edi + 014Eh]
mov byte ptr [esi + 014Eh], dl
mov al, byte ptr [edi + 014Fh]
mov byte ptr [esi + 014Fh], al
mov cl, byte ptr [edi + 0150h]
mov byte ptr [esi + 0150h], cl
mov dl, byte ptr [edi + 0151h]
mov byte ptr [esi + 0151h], dl
mov al, byte ptr [edi + 0152h]
mov byte ptr [esi + 0152h], al
mov cl, byte ptr [edi + 0153h]
mov byte ptr [esi + 0153h], cl
mov dl, byte ptr [edi + 0154h]
mov byte ptr [esi + 0154h], dl
mov ax, word ptr [edi + 0156h]
mov word ptr [esi + 0156h], ax
lea ecx, [edi + 0158h]
mov eax, dword ptr [ecx]
lea edx, [esi + 0158h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov ecx, edi
lea eax, [esi + 0164h]
sub ecx, esi
mov ebp, 020h
loc_45e1b6:
mov dl, byte ptr [eax + ecx*1]
mov byte ptr [eax], dl
inc eax
dec ebp
jne short loc_45e1b6
mov eax, dword ptr [edi + 0184h]
mov dword ptr [esi + 0184h], eax
mov cl, byte ptr [edi + 0188h]
mov byte ptr [esi + 0188h], cl
mov edx, dword ptr [edi + 018Ch]
pop edi
mov dword ptr [esi + 018Ch], edx
mov eax, esi
pop esi
pop ebp
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
