.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7e86d0
public loc_7e86fc
public loc_7e872d
public loc_7e872e
public loc_7e8732
public loc_7e875a
public loc_7e8775
public loc_7e8785
public loc_7e8795
.text segment byte public use32 'CODE'
sub_7e86d0:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
mov edx, dword ptr [eax + 01448h]
push edi
mov ebp, dword ptr [eax + esi*4 + 0B54h]
lea ecx, [esi + esi*1]
cmp ecx, edx
mov dword ptr [esp + 014h], ebp
jg near ptr loc_7e8795
mov edi, dword ptr [esp + 018h]
loc_7e86fc:
jge short loc_7e8732
mov esi, dword ptr [eax + ecx*4 + 0B58h]
mov ebp, dword ptr [eax + ecx*4 + 0B54h]
mov dx, word ptr [edi + esi*4]
mov bx, word ptr [edi + ebp*4]
cmp dx, bx
jb short loc_7e872d
jne short loc_7e872e
mov dl, byte ptr [esi + eax*1 + 01450h]
mov bl, byte ptr [eax + ebp*1 + 01450h]
db 03Ah,0D3h ; cmp dl, bl
ja short loc_7e872e
loc_7e872d:
inc ecx
loc_7e872e:
mov ebp, dword ptr [esp + 014h]
loc_7e8732:
mov esi, dword ptr [eax + ecx*4 + 0B54h]
mov dx, word ptr [edi + ebp*4]
mov bx, word ptr [edi + esi*4]
cmp dx, bx
jb short loc_7e8775
jne short loc_7e875a
mov dl, byte ptr [eax + ebp*1 + 01450h]
mov bl, byte ptr [esi + eax*1 + 01450h]
db 03Ah,0D3h ; cmp dl, bl
jbe short loc_7e8785
loc_7e875a:
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ecx
add ecx, ecx
mov dword ptr [eax + edx*4 + 0B54h], esi
mov edx, dword ptr [eax + 01448h]
cmp ecx, edx
jle short loc_7e86fc
loc_7e8775:
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop esi
mov dword ptr [eax + ecx*4 + 0B54h], ebp
pop ebp
pop ebx
ret
loc_7e8785:
mov edx, dword ptr [esp + 01Ch]
pop edi
pop esi
mov dword ptr [eax + edx*4 + 0B54h], ebp
pop ebp
pop ebx
ret
loc_7e8795:
mov dword ptr [eax + esi*4 + 0B54h], ebp
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
